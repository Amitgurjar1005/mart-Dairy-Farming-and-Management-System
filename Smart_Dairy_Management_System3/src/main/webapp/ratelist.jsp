<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Milk Rate List</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f9f9f9;
        margin: 20px;
        padding: 0;
    }
    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }
    table {
        width: 95%;
        margin: 0 auto;
        border-collapse: collapse;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        background-color: #fff;
        border-radius: 8px;
        overflow: hidden;
    }
    th, td {
        padding: 12px 15px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #007BFF;
        color: #fff;
    }
    tr:hover {
        background-color: #f1f1f1;
    }
    tr:nth-child(even) td {
        background-color: #fdfdfd;
    }
    td.notes {
        text-align: left;
        padding-left: 20px;
    }
</style>
</head>
<body>

<h2>Milk Rate List</h2>

<table>
    <tr>
        <th>Milk Type</th>
        <th>Fat %</th>
        <th>SNF %</th>
        <th>Temperature Condition</th>
        <th>Rate per Liter (₹)</th>
        <th>Notes</th>
    </tr>
    <tr><td>Cow Milk</td><td>3.0</td><td>8.2</td><td>Slightly sour</td><td>40</td><td class="notes">Lower quality, reduce rate</td></tr>
    <tr><td>Cow Milk</td><td>3.5</td><td>8.5</td><td>Normal</td><td>50</td><td class="notes">Fresh standard quality</td></tr>
    <tr><td>Cow Milk</td><td>4.0</td><td>8.5</td><td>Chilled</td><td>57</td><td class="notes">Fresh & chilled</td></tr>
    <tr><td>Cow Milk</td><td>4.0</td><td>8.8</td><td>Normal</td><td>55</td><td class="notes">Higher fat, premium</td></tr>
    <tr><td>Cow Milk</td><td>4.2</td><td>9.0</td><td>Chilled</td><td>60</td><td class="notes">Premium chilled cow milk</td></tr>
    <tr><td>Buffalo Milk</td><td>5.5</td><td>8.8</td><td>Slightly sour</td><td>60</td><td class="notes">Slightly off-quality</td></tr>
    <tr><td>Buffalo Milk</td><td>6.0</td><td>9.0</td><td>Normal</td><td>65</td><td class="notes">Standard buffalo milk</td></tr>
    <tr><td>Buffalo Milk</td><td>6.5</td><td>9.2</td><td>Normal</td><td>70</td><td class="notes">High fat, premium quality</td></tr>
    <tr><td>Buffalo Milk</td><td>6.8</td><td>9.0</td><td>Chilled</td><td>75</td><td class="notes">Premium chilled buffalo milk</td></tr>
    <tr><td>Buffalo Milk</td><td>7.0</td><td>9.2</td><td>Chilled</td><td>78</td><td class="notes">Extra fat premium buffalo milk</td></tr>
    <tr><td>Cow Milk</td><td>3.8</td><td>8.7</td><td>Normal</td><td>53</td><td class="notes">Good quality cow milk</td></tr>
    <tr><td>Cow Milk</td><td>3.6</td><td>8.6</td><td>Chilled</td><td>55</td><td class="notes">Chilled cow milk</td></tr>
</table>

</body>
</html>
