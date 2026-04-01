### B+ tree example


```Mermaid
%%{init: {'theme': 'base', 'themeVariables': {
    'edgeLabelBackground': '#7BB369'
}}}%%
graph TD
    Root["<b>ROOT</b><br/>57 | 91"]

    L1A["17 | 36"]
    L1B["59 | 65 | 78"]
    L1C["97"]

    L2A["3 | 14"]
    L2B["17 | 20"]
    L2C["38 | 55"]
    L2D["57 | 58"]
    L2E["59 | 60"]
    L2F["65 | 68 | 70"]
    L2G["78 | 80"]
    L2H["91 | 93"]
    L2I["97 | 100"]

    %% Root -> Level 1
    Root -->|"< 57"| L1A
    Root -->|"57–91"| L1B
    Root -->|"≥ 91"| L1C

    %% Level 1 -> Level 2 (leaves)
    L1A -->|"< 17"| L2A
    L1A -->|"17–36"| L2B
    L1A -->|"≥ 36"| L2C

    L1B -->|"< 59"| L2D
    L1B -->|"59–65"| L2E
    L1B -->|"65–78"| L2F
    L1B -->|"≥ 78"| L2G

    L1C -->|"< 97"| L2H
    L1C -->|"≥ 97"| L2I

    %% Leaf linked list represented as invisible edges to preserve horizontal layout
    %% (B+ tree leaf chain: L2A → L2B → L2C → L2D → L2E → L2F → L2G → L2H → L2I)
    %% L2A ~~~ L2B
    %% L2B ~~~ L2C
    %% L2C ~~~ L2D
    %% L2D ~~~ L2E
    %% L2E ~~~ L2F
    %% L2F ~~~ L2G
    %% L2G ~~~ L2H
    %% L2H ~~~ L2I

    %% Styling
    classDef root    fill:#4A90D9,stroke:#2C5F8A,color:#fff,font-weight:bold
    classDef internal fill:#7BB369,stroke:#4A7A3A,color:#fff
    classDef leaf    fill:#F5F0E8,stroke:#A0856B,color:#333

    class Root root
    class L1A,L1B,L1C internal
    class L2A,L2B,L2C,L2D,L2E,L2F,L2G,L2H,L2I leaf
```


### Time Complexity

| Operation   | Time Complexity          | Description                                  |
|-------------|--------------------------|----------------------------------------------|
| Search      | $\mathcal{O}(\log_b n)$  | Traverse from root to leaf                   |
| Insertion   | $\mathcal{O}(\log_b n)$  | Search + potential split propagation         |
| Deletion    | $\mathcal{O}(\log_b n)$  | Search + potential merge/redistribution      |

---


### Serach Example

```Mermaid
%%{init: {'theme': 'base', 'themeVariables': {
    'edgeLabelBackground': '#7BB369'
}}}%%
graph TD
      Root["<b>ROOT</b><br/>57 | 91"]

    L1A["17 | 36"]
    L1B["59 | 65 | 78"]
    L1C["97"]

    ColA["..."]
    ColC["..."]

    L2D["57 | 58"]
    L2E["<b>59 | 60</b> ✓"]
    L2F["65 | 68 | 70"]
    L2G["78 | 80"]


 r04[("record r04<br/>─────────<br/>id: 60<br/>name: 'Alice'<br/>dept: 'CS'")]
    %% Root -> Level 1: search path highlighted, others collapsed
    Root -. "< 57" .-> L1A
    Root ==>|"57 ≤ 60 < 91 ?"| L1B
    Root -. "≥ 91" .-> L1C

    %% Collapsed branches
    L1A -. "..." .-> ColA
    L1C -. "..." .-> ColC

    %% L1B -> leaves: search path highlighted
    L1B -->|"< 59"| L2D
    L1B ==>|"59 ≤ 60 < 65 ?"| L2E
    L1B -->|"65–78"| L2F
    L1B -->|"≥ 78"| L2G
    L2E --> r04
    %% Styling
    classDef root    fill:#4A90D9,stroke:#2C5F8A,color:#fff,font-weight:bold
    classDef internal fill:#7BB369,stroke:#4A7A3A,color:#fff
    classDef leaf    fill:#F5F0E8,stroke:#A0856B,color:#333
classDef record    fill:#EEF4FF,stroke:#4A90D9,color:#333


    class Root root
    class L1A,L1B,L1C internal
    class L2A,L2B,L2C,L2D,L2E,L2F,L2G,L2H,L2I leaf
    class r04 record
```