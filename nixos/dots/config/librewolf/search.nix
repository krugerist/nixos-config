{
  Default = "Startpage (EU)";
  DefaultPrivate = "Startpage (EU)";
  PreventInstalls = true;
  SearchSuggestEnabled = true;

  # useless
  Remove = [
    "DuckDuckGo No-AI"
    "Mojeek"
    "Startpage"
  ];

  Add = [
    {
      Name = "Startpage (EU)";
      Alias = "spe";
      URLTemplate = "https://eu.startpage.com/sp/search?q={searchTerms}";
      SuggestURLTemplate = "https://eu.startpage.com/osuggestions?q={searchTerms}";
    }
    {
      Name = "Startpage (Global)";
      Alias = "sp";
      URLTemplate = "https://www.startpage.com/sp/search?q={searchTerms}";
      SuggestURLTemplate = "https://www.startpage.com/osuggestions?q={searchTerms}";
    }
    {
      Name = "SearXNG";
      Alias = "srx";
      URLTemplate = "https://search.disroot.org/search?q={searchTerms}";
      SuggestURLTemplate = "https://search.disroot.org/autocompleter?q={searchTerms}";
    }
  ];
}
