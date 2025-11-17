library(shiny)
library(shinydashboard)
library(DT) 
library(ggplot2)
library(plotly)

MyRandData <- list( 
  Age = c(23, 45, 31, 52, 41, 29, 33, 48, 37, 26),
  Salary = c(5000, 7500, 6200, 8800, 7900, 5400, 6100, 8300, 7200, 5800),
  Performance = c(88, 92, 76, 95, 89, 84, 79, 93, 90, 81)
)

dataku_dict <- MyRandData
dataku_df <- as.data.frame(dataku_dict)
# ============================

ui <- dashboardPage(
  dashboardHeader(title = "Hello friends"),
  dashboardSidebar(
    sidebarMenu(
      menuItem("Show Data", tabName = "showdata", icon = icon("list")),
      menuItem("Data Science Analysis", tabName = "datascience", icon = icon("sliders"))
    )
  ),
  dashboardBody(
    tabItems(
      tabItem(tabName = "showdata",
              h2("Data"),
              br(),
              br(),
              box(status = "info", width = 12,
                  DT::DTOutput("showdataku")
              )
      ),
      tabItem(tabName = "datascience",
              h2("Visuaisasi"),
              br(),
              tabBox( width = 12,
                      tabPanel("TAB 1",
                               h5("Data"),
                               selectInput("pilihvariabelku", "Pilih variabel", 
                                           choices = names(dataku_df), 
                                           multiple = TRUE, 
                                           selected = names(dataku_df)[1]),
                               br(),
                               verbatimTextOutput("deskripsi")
                      ),
                      tabPanel("TAB 2",
                               h5("Visualisasi"),
                               br(),
                               selectInput("pilihvariabel", "Pilih variabel", 
                                           choices = names(dataku_df)),
                               br(),
                               fluidRow(
                                 box(plotlyOutput("plot1", height = 250)),
                                 box(
                                   title = "Controls",
                                   sliderInput("slider", 
                                               "Number of observations:", 
                                               1, nrow(dataku_df), 10)
                                 )
                               )
                      )
              )
      )
    )
  )
)

server <- function(input, output) {
  
  # Output plot 
  output$plot1 <- renderPlotly({
    histdata <- dataku_df[, input$pilihvariabel]
    dataku <- histdata[seq_len(input$slider)]
    dataku <- data.frame(x = dataku)
    
    plotku <- ggplot(data = dataku, aes(x)) +
      geom_histogram(fill = "lightblue", color = "darkblue") +
      labs(title = "Distribution of Selected Variable",
           x = "Value",
           y = "Frequency") +
      theme_minimal()
    
    ggplotly(plotku)
  })
  
  # Output show data
  output$showdataku <- DT::renderDT({
    dataku_df
  })
  
  # Output deskripsi data
  output$deskripsiku <- renderPrint({
    summary(dataku_df[, input$pilihvariabelku])
  })
  
}

shinyApp(ui, server)
