package com.apple.android.music.model;

import java.util.Map;

public interface CollectionItemView {
    int getContentType();
    long getPersistentId();
    long getCollectionPersistentId();
    Map<ArtworkVariantType, String> getAllArtworkTokens();
    ArtworkVariantsInfo getArtworkVariantsInfo();
    void setArtworkVariantsInfo(String colours);
}
