
library(shiny)
library(tidyverse)

# 1. Importation des données
musees <- read_delim(
  "data.csv",
  delim = ";",
  na = c("", "NA", "Inconnu"),
  show_col_types = FALSE
)

# 2. Préparation des données
valeur_unique <- function(x) {
  x <- unique(na.omit(x))
  if (length(x) == 1) as.numeric(x) else NA_real_
}

texte_unique <- function(x) {
  x <- na.omit(x)
  if (length(x) > 0) as.character(x[1]) else NA_character_
}

musees <- musees %>%
  filter(!is.na(IDPatrimostat), !is.na(annee)) %>%
  group_by(IDPatrimostat, annee) %>%
  summarise(
    nom = texte_unique(nom_du_musee),
    region = texte_unique(region),
    total = valeur_unique(total),
    payant = valeur_unique(payant),
    gratuit = valeur_unique(gratuit),
    .groups = "drop"
  )

# 3. Interface
ui <- fluidPage(
  
  theme = bslib::bs_theme(
    version = 5,
    primary = "#702D45",
    bg = "#FCF8F9",
    fg = "#35242B"
  ),
  
  titlePanel("MuséeActu | Analyse de la fréquentation des musées"),
  
  sidebarLayout(
    
    sidebarPanel(
      h4("Filtres"),
      
      sliderInput(
        "annees", "Période étudiée",
        min = 2014, max = 2024,
        value = c(2014, 2024), sep = ""
      ),
      
      selectInput(
        "region", "Région",
        choices = c("Toutes", sort(unique(na.omit(musees$region))))
      )
    ),
    
    mainPanel(
      tabsetPanel(
        
        # ONGLET 0 : ACCUEIL
        tabPanel(
          "Accueil",
          
          br(),
          
          div(
            style = "background-color:#702D45; color:white; padding:35px; border-radius:12px; margin-bottom:25px;",
            
            h1("Bienvenue sur MuséeActu"),
            h4("La fréquentation des musées français en données."),
            p("Explorer, comprendre et comparer la fréquentation des musées de France.")
          ),
          
          h3("À propos du projet"),
          
          p("MuséeActu est un tableau de bord interactif consacré à l'étude de la fréquentation des musées de France entre 2014 et 2024."),
          
          p("Il permet d'explorer son évolution au fil des années, de comparer les établissements et les régions, et d'analyser la répartition des entrées payantes et gratuites."),
          
          br(),
          
          h3("Notre problématique"),
          
          wellPanel(
            p(
              style = "font-size:17px; font-weight:bold; color:#702D45;",
              "Comment la fréquentation des musées a-t-elle évolué et quelles différences observe-t-on entre les établissements ?"
            )
          ),
          
          br(),
          
          h3("Les données étudiées"),
          
          p("Période : 2014 à 2024"),
          p("Source : Ministère de la Culture"),
          p("Format : fichier CSV"),
          p("Outil de réalisation : R et Shiny"),
          
          br(),
          
          h3("Source officielle"),
          
          p("Les données utilisées sont issues du jeu de données Fréquentation des Musées de France."),
          
          tags$a(
            href = "https://www.data.gouv.fr/datasets/frequentation-des-musees-de-france-1?resource_id=7708e380-e7f8-4b56-936a-5d2a262d852d",
            target = "_blank",
            "Consulter le jeu de données sur data.gouv.fr"
          )
        ),
        
        # ONGLET 1 : VUE D'ENSEMBLE
        tabPanel(
          "Vue d'ensemble",
          
          br(),
          h3("Les chiffres clés"),
          
          fluidRow(
            column(4, wellPanel(
              h4("Entrées totales"),
              h3(textOutput("total"))
            )),
            column(4, wellPanel(
              h4("Nombre de musées"),
              h3(textOutput("nb_musees"))
            )),
            column(4, wellPanel(
              h4("Fréquentation moyenne par musée"),
              h3(textOutput("moyenne"))
            ))
          ),
          
          h4("Évolution générale"),
          plotOutput("evolution"),
          
          p("Les résultats dépendent du nombre de musées recensés chaque année.")
        ),
        
        # ONGLET 2 : EVOLUTION
        tabPanel(
          "Évolution",
          
          br(),
          h3("Comment évolue la fréquentation ?"),
          plotOutput("evolution_detail"),
          
          h4("Nombre de musées recensés par année"),
          plotOutput("nombre_annuel")
        ),
        
        # ONGLET 3 : TYPES D'ENTREES
        tabPanel(
          "Types d'entrées",
          
          br(),
          h3("Entrées payantes et gratuites"),
          plotOutput("entrees"),
          
          p("Les sommes sont calculées sur les valeurs renseignées.")
        ),
        
        # ONGLET 4 : COMPARAISON
        tabPanel(
          "Comparaison",
          
          br(),
          h3("Les musées les plus fréquentés"),
          plotOutput("classement"),
          
          h4("Évolution entre 2014 et 2024"),
          plotOutput("comparaison"),
          
          p("La comparaison porte uniquement sur les musées renseignés aux deux dates.")
        ),
        
        # ONGLET 5 : TERRITOIRES
        tabPanel(
          "Territoires",
          
          br(),
          h3("Fréquentation par région"),
          plotOutput("regions"),
          
          p("Les régions sont comparées selon leur fréquentation annuelle moyenne sur la période sélectionnée.")
        ),
        
        # ONGLET 6 : CONCENTRATION
        tabPanel(
          "Concentration",
          
          br(),
          h3("Quel poids représentent les 10 musées les plus fréquentés ?"),
          
          h4("Part des 10 premiers musées"),
          h3(textOutput("part_top10")),
          
          plotOutput("concentration"),
          
          p("La concentration est calculée à partir de la fréquentation annuelle moyenne de chaque musée.")
        )
      )
    )
  )
)

# 4. Calculs et graphiques
server <- function(input, output) {
  
  donnees <- reactive({
    resultat <- musees %>%
      filter(
        annee >= input$annees[1],
        annee <= input$annees[2]
      )
    
    if (input$region != "Toutes") {
      resultat <- resultat %>% filter(region == input$region)
    }
    
    resultat
  })
  
  # INDICATEURS
  output$total <- renderText({
    format(sum(donnees()$total, na.rm = TRUE), big.mark = " ")
  })
  
  output$nb_musees <- renderText({
    n_distinct(donnees()$IDPatrimostat)
  })
  
  output$moyenne <- renderText({
    format(round(mean(donnees()$total, na.rm = TRUE)), big.mark = " ")
  })
  
  # EVOLUTION GENERALE
  output$evolution <- renderPlot({
    donnees() %>%
      group_by(annee) %>%
      summarise(total = sum(total, na.rm = TRUE)) %>%
      ggplot(aes(annee, total)) +
      geom_line(color = "#702D45", linewidth = 1.2) +
      geom_point(color = "#A65370", size = 3) +
      scale_y_continuous(
        labels = scales::label_number(scale = 1e-6, suffix = " M")
      ) +
      labs(x = "Année", y = "Nombre d'entrées") +
      theme_minimal()
  })
  
  output$evolution_detail <- renderPlot({
    donnees() %>%
      group_by(annee) %>%
      summarise(total = sum(total, na.rm = TRUE)) %>%
      ggplot(aes(annee, total)) +
      geom_area(fill = "#D9A6B7", alpha = 0.4) +
      geom_line(color = "#702D45", linewidth = 1.2) +
      geom_point(color = "#702D45", size = 2) +
      scale_y_continuous(
        labels = scales::label_number(scale = 1e-6, suffix = " M")
      ) +
      labs(x = "Année", y = "Nombre d'entrées") +
      theme_minimal()
  })
  
  # NOMBRE DE MUSEES PAR ANNEE
  output$nombre_annuel <- renderPlot({
    donnees() %>%
      filter(!is.na(total)) %>%
      group_by(annee) %>%
      summarise(nombre = n_distinct(IDPatrimostat)) %>%
      ggplot(aes(annee, nombre)) +
      geom_col(fill = "#A65370") +
      labs(x = "Année", y = "Nombre de musées") +
      theme_minimal()
  })
  
  # ENTREES PAYANTES ET GRATUITES
  output$entrees <- renderPlot({
    donnees() %>%
      group_by(annee) %>%
      summarise(
        Payantes = sum(payant, na.rm = TRUE),
        Gratuites = sum(gratuit, na.rm = TRUE)
      ) %>%
      pivot_longer(
        cols = c(Payantes, Gratuites),
        names_to = "Type",
        values_to = "Entrees"
      ) %>%
      ggplot(aes(annee, Entrees, color = Type)) +
      geom_line(linewidth = 1.2) +
      geom_point(size = 2) +
      scale_color_manual(values = c(
        "Payantes" = "#702D45",
        "Gratuites" = "#D9A6B7"
      )) +
      scale_y_continuous(
        labels = scales::label_number(scale = 1e-6, suffix = " M")
      ) +
      labs(x = "Année", y = "Nombre d'entrées", color = "Type") +
      theme_minimal()
  })
  
  # CLASSEMENT DES MUSEES
  classement_data <- reactive({
    donnees() %>%
      filter(!is.na(total), !is.na(nom)) %>%
      group_by(IDPatrimostat, nom) %>%
      summarise(
        moyenne = mean(total),
        annees = n(),
        .groups = "drop"
      ) %>%
      arrange(desc(moyenne))
  })
  
  output$classement <- renderPlot({
    req(nrow(classement_data()) > 0)
    
    classement_data() %>%
      slice_max(moyenne, n = 10) %>%
      ggplot(aes(reorder(nom, moyenne), moyenne)) +
      geom_col(fill = "#A65370") +
      coord_flip() +
      labs(x = NULL, y = "Entrées moyennes par année") +
      theme_minimal()
  })
  
  # COMPARAISON 2014 / 2024
  output$comparaison <- renderPlot({
    validate(
      need(all(c(2014, 2024) >= input$annees[1] &
                 c(2014, 2024) <= input$annees[2]),
           "Pour cette comparaison, sélectionnez une période incluant 2014 et 2024.")
    )
    
    comparaison_data <- donnees() %>%
      filter(annee %in% c(2014, 2024), !is.na(total)) %>%
      select(IDPatrimostat, nom, annee, total) %>%
      pivot_wider(names_from = annee, values_from = total) %>%
      filter(!is.na(`2014`), !is.na(`2024`)) %>%
      mutate(evolution = `2024` - `2014`)
    
    validate(need(nrow(comparaison_data) > 0, "Aucun musée renseigné sur les deux années."))
    
    comparaison_data %>%
      slice_max(abs(evolution), n = 10) %>%
      ggplot(aes(reorder(nom, evolution), evolution,
                 fill = evolution > 0)) +
      geom_col() +
      coord_flip() +
      scale_fill_manual(
        values = c("TRUE" = "#702D45", "FALSE" = "#D9A6B7"),
        labels = c("FALSE" = "Baisse", "TRUE" = "Hausse")
      ) +
      labs(x = NULL, y = "Différence d'entrées", fill = "Évolution") +
      theme_minimal()
  })
  
  # COMPARAISON DES REGIONS
  output$regions <- renderPlot({
    donnees() %>%
      filter(!is.na(total), !is.na(region)) %>%
      group_by(region, annee) %>%
      summarise(total = sum(total), .groups = "drop") %>%
      group_by(region) %>%
      summarise(moyenne = mean(total), .groups = "drop") %>%
      slice_max(moyenne, n = 15) %>%
      ggplot(aes(reorder(region, moyenne), moyenne)) +
      geom_col(fill = "#702D45") +
      coord_flip() +
      scale_y_continuous(
        labels = scales::label_number(scale = 1e-6, suffix = " M")
      ) +
      labs(x = NULL, y = "Entrées annuelles moyennes") +
      theme_minimal()
  })
  
  # CONCENTRATION
  concentration_data <- reactive({
    classement_data() %>%
      mutate(part = moyenne / sum(moyenne, na.rm = TRUE))
  })
  
  output$part_top10 <- renderText({
    donnees_top <- concentration_data()
    
    if (nrow(donnees_top) == 0) return("Données insuffisantes")
    
    part <- sum(head(donnees_top$part, 10), na.rm = TRUE) * 100
    paste0(round(part, 1), " %")
  })
  
  output$concentration <- renderPlot({
    req(nrow(concentration_data()) > 0)
    
    concentration_data() %>%
      slice_max(moyenne, n = 10) %>%
      ggplot(aes(reorder(nom, moyenne), moyenne)) +
      geom_col(fill = "#A65370") +
      coord_flip() +
      labs(x = NULL, y = "Entrées moyennes par année") +
      theme_minimal()
  })
}

# 5. Lancement
shinyApp(ui = ui, server = server)
