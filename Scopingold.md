# Introduction
The scoping review helper lets you collect and merge the results of queries to Web of Science and Scopus. [read more](#document-upload)

You can then work in teams to check each document in a query, or each document in a sample of a query, and mark it as relevant or not. [read more](#screening-results)

There are tools for sorting documents and you can download metadata from sets of documents for further analysis [read more](#documents)

# Pages

## [Home](https://apsis.mcc-berlin.net/scoping/) (Queries)
![Home](https://github.com/mcallaghan/tmv/raw/master/documentation/home.png)
This page shows you a list of active queries and lets you download new queries

### Query Manager

#### Filter
By default the home page only shows queries you created. Click the user and technology buttons to include or exclude queries by user and technology. !Note: Any changes made to the table will not be reflected in the filters until you refresh the page

#### Query Table
This table displays the queries that match the filter above. Click on the link in the idea column to go to the [main query page](#query) for that query. Click on the link in the Documents column to view the [Documents](#documents) page - if the documents have not been updated, click the [View progress](#query-progress) link to view the query's progress and upload the documents once they are finished.

### Query Getter
You can use this form to submit a new query. We will download the metadata for the documents returned by this query bit by bit from Web of Science or Scopus.

## [Query Progress](https://apsis.mcc-berlin.net/scoping/)
![Home](https://github.com/mcallaghan/tmv/raw/master/documentation/qprogress.png)
This page shows the progress of the query getter. We download a query in the background, and print the output to a log file to show you how far through the process is. During initialisation, the log file may not be visible straight away, and you may need to refresh the page a few times before the page loads correctly. Once query getter has finished, you will be able to upload the document metadata to the database with a button below the log printout. This may also take some time, as because we combine references from multiple sources, we need to check each new document against the old database (accounting for slight variations in title) before adding it, to prevent duplicate documents.

## [Documents](https://apsis.mcc-berlin.net/scoping/)
![Home](https://github.com/mcallaghan/tmv/raw/master/documentation/documents.png)
### Fields
The Documents page lets you view the downloaded metadata for the documents associated with each query. A list of available fields appears at the top. Click on a greyed out field to add it as a column. Click the filter button in each field to send the field code to the first available box in the filter form. Clicking on the usernames will show the ratings that user gave for each document. If users have rated documents for multiple tags in each query, filter by tag to prevent duplicate results.
### Filter
This form filters documents: 
- Enter a field into the first empty box by clicking on the filter button in the field; 
- Choose an operator
- Enter the value
- Combine multiple conditions by selecting AND or OR (a new row will appear)
If you want to save this filter for later (documents are assigned to users by tag and query), write a tag name for the filter and click save. To tag all documents, leave the name blank.

Download the fields for the documents that match the filter by clicking Download.

### Table
The table shows the selected fields of the first 100 documents that match the filter applied (if any). Click the arrows by the field titles to sort the documents (note that sorting by multiple fields works imperfectly).

When User fields are selected, click the value to toggle the relevance ratings.

## [Query](https://apsis.mcc-berlin.net/query/)
![Query](https://github.com/mcallaghan/tmv/raw/master/documentation/query.png)

### Tag table
The first table contains a list of tags associated with the selected query. If documents from a tag have been assigned to users, the columns show some basic information about the results of the screening, otherwise, you will see a slider, with which you can adjust the number of documents from the tag which you want to assign to users. Click delete to delete this tag and its associated user/document assignments.

### Criteria
Enter text here that describes the inclusion/exclusion criteria for the query. This will appear on the screening page as a reminder to users. You can use html to customise text appearance, e.g.
```
This document is about 
<ul>
<li><b>Biochar</b>
<li><i>Climate Change</i>
``` 
will appear as

This document is about 
<ul>
<li><b>Biochar</b>
<li><i>Climate Change</i>
</ul>

Press the **Save changes** button to save any changes you make to the criteria

## User table
This table contains a list of users. Press the switch in the active column to associate them with this query. Once they are associated with the query they can be assigned documents to screen.

## Assignment box
This box completes the assignment of documents. Choose between **Split Documents** (to divide the documents equally between the active users) Or **Double Check Documents** (to assign each document to every user), and press the assign button to complete the document assignment.

To remove all document-user assignments from this query, press the *remove* button

## [User](https://apsis.mcc-berlin.net/user/)
![User](https://github.com/mcallaghan/tmv/raw/master/documentation/query.png)
The *user* page shows each user a list of query-tag combinations for which they have been assigned documents for review. The most important column is the **To review** column, which shows assigned documents which have not yet been reviewed. Click on the highlighted numbers in that column to begin / resume reviewing those documents. The **Reviewed** column allows you to rescreen all documents which have already been screened. The two other columns allow you to rescreen all the documents in each respective category.

This page also gives an overview of the relevance. The percentage is calculated as the number of documents marked relevant over the number of documents marked **relevant** *or* **irrelevant**.

## Screen

# Vignettes
## Document upload

## Screening results
### Assigning documents to users
From the [Home]() page
- find the appropriate query, using the user and technology buttons to filter queries
- click on the link in the Documents column.

![qselect](https://github.com/mcallaghan/tmv/raw/master/documentation/qselect.gif)
From the [Documents]() Page

- tag all the documents, or filter and tag the documents if desired, and go to the query page

![tagall](https://github.com/mcallaghan/tmv/raw/master/documentation/tagall.gif)

From the [Query]() Page
- define the inclusion/exclusion criteria which will appear when screening documents
- assign users to the the query
- drag the slider to adjust the number of documents to be screened
- select between *double check* and *split documents*
- click *assign* to assign the documents

![assign](https://github.com/mcallaghan/tmv/raw/master/documentation/assign.gif)

### Screen Assigned Documents
From the user page
- Click on the link in the *To Review* for the query you want to screen 
- For each document, choose the button from the four buttons which best describes the relevance of this document
   - You can add notes 
   - If you think the document is associated with another technology, click the grey button for that technology
   - You can exit and return to the same place at any time
   - You can go back if you made a mistake, or revisit your results by clicking on the *reviewed* link in your user page 

![screen](https://github.com/mcallaghan/tmv/raw/master/documentation/screen.gif)

### Compare Screening results
From the [Documents]() page
- Select the tag field, and filter results by the appropriate tag
- From the greyed out fields, select the users for whom you want to compare ratings (this may take some time to load)
- You can compare ratings for each document, and adjust ratings by clicking on the appropriate table cell
- You can view document relevance percentages at your user page
- You can download the rated documents by clicking on the download button (all selected fields are included in a csv file)

![compare screen](https://github.com/mcallaghan/tmv/raw/master/documentation/compare_screen.gif)