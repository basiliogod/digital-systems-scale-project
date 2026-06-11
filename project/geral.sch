<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan3" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="Borrow" />
        <signal name="Tare(10:0)" />
        <signal name="preco_cent(8:0)" />
        <signal name="produto(1:0)" />
        <signal name="preco_com_taxa(17:0)" />
        <signal name="XLXN_100(17:0)" />
        <signal name="XLXN_105(11:0)" />
        <signal name="Botao" />
        <signal name="Taxa(10:0)" />
        <signal name="preco_sem_taxa(17:0)" />
        <signal name="peso_sem_tara(11:0)" />
        <signal name="XLXN_106(11:0)" />
        <signal name="XLXN_107(17:0)" />
        <signal name="XLXN_108(11:0)" />
        <signal name="XLXN_109(8:0)" />
        <signal name="XLXN_110(17:0)" />
        <port polarity="Output" name="Borrow" />
        <port polarity="Input" name="Tare(10:0)" />
        <port polarity="Input" name="produto(1:0)" />
        <port polarity="Output" name="preco_com_taxa(17:0)" />
        <port polarity="Input" name="Botao" />
        <port polarity="Input" name="Taxa(10:0)" />
        <port polarity="Output" name="preco_sem_taxa(17:0)" />
        <port polarity="Input" name="peso_sem_tara(11:0)" />
        <blockdef name="ArmazenamentoPrecos">
            <timestamp>2023-12-18T12:56:26</timestamp>
            <rect width="464" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="528" y="-44" height="24" />
            <line x2="592" y1="-32" y2="-32" x1="528" />
        </blockdef>
        <blockdef name="balance_subtractor">
            <timestamp>2023-12-21T10:55:30</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="multiplicacao">
            <timestamp>2023-12-21T10:31:4</timestamp>
            <rect width="64" x="320" y="148" height="24" />
            <line x2="384" y1="160" y2="160" x1="320" />
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="84" height="24" />
            <line x2="0" y1="96" y2="96" x1="64" />
            <rect width="64" x="320" y="20" height="24" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <rect width="256" x="64" y="-128" height="320" />
        </blockdef>
        <blockdef name="AdicionaTaxa">
            <timestamp>2024-1-3T19:35:8</timestamp>
            <rect width="64" x="0" y="84" height="24" />
            <line x2="0" y1="96" y2="96" x1="64" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="464" y="-44" height="24" />
            <line x2="528" y1="-32" y2="-32" x1="464" />
            <rect width="400" x="64" y="-64" height="256" />
        </blockdef>
        <block symbolname="ArmazenamentoPrecos" name="XLXI_25">
            <blockpin signalname="produto(1:0)" name="identificador_produto(1:0)" />
            <blockpin signalname="preco_cent(8:0)" name="preco_por_kg(8:0)" />
        </block>
        <block symbolname="balance_subtractor" name="XLXI_48">
            <blockpin signalname="peso_sem_tara(11:0)" name="a(11:0)" />
            <blockpin signalname="Tare(10:0)" name="Tare(10:0)" />
            <blockpin signalname="Borrow" name="Borrow" />
            <blockpin signalname="XLXN_105(11:0)" name="result(11:0)" />
        </block>
        <block symbolname="multiplicacao" name="XLXI_52">
            <blockpin signalname="XLXN_105(11:0)" name="peso_g(11:0)" />
            <blockpin signalname="preco_cent(8:0)" name="preco_cent(8:0)" />
            <blockpin signalname="XLXN_100(17:0)" name="preco_final(17:0)" />
            <blockpin signalname="preco_sem_taxa(17:0)" name="preco_final_b(17:0)" />
        </block>
        <block symbolname="AdicionaTaxa" name="XLXI_55">
            <blockpin signalname="Botao" name="botao_fimcompra" />
            <blockpin signalname="XLXN_100(17:0)" name="preco_produto(17:0)" />
            <blockpin signalname="Taxa(10:0)" name="taxa(10:0)" />
            <blockpin signalname="preco_com_taxa(17:0)" name="preco_total(17:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <branch name="Borrow">
            <wire x2="1072" y1="736" y2="736" x1="1024" />
        </branch>
        <branch name="Tare(10:0)">
            <wire x2="640" y1="800" y2="800" x1="624" />
        </branch>
        <branch name="preco_cent(8:0)">
            <wire x2="1360" y1="1024" y2="1024" x1="1344" />
            <wire x2="1376" y1="896" y2="896" x1="1360" />
            <wire x2="1360" y1="896" y2="1024" x1="1360" />
        </branch>
        <branch name="produto(1:0)">
            <wire x2="752" y1="1024" y2="1024" x1="720" />
        </branch>
        <iomarker fontsize="28" x="624" y="800" name="Tare(10:0)" orien="R180" />
        <iomarker fontsize="28" x="1072" y="736" name="Borrow" orien="R0" />
        <branch name="preco_com_taxa(17:0)">
            <wire x2="2848" y1="576" y2="576" x1="2768" />
        </branch>
        <instance x="640" y="832" name="XLXI_48" orien="R0">
        </instance>
        <instance x="752" y="1056" name="XLXI_25" orien="R0">
        </instance>
        <iomarker fontsize="28" x="720" y="1024" name="produto(1:0)" orien="R180" />
        <branch name="XLXN_100(17:0)">
            <wire x2="1984" y1="832" y2="832" x1="1760" />
            <wire x2="1984" y1="576" y2="832" x1="1984" />
            <wire x2="2240" y1="576" y2="576" x1="1984" />
        </branch>
        <branch name="XLXN_105(11:0)">
            <wire x2="1040" y1="800" y2="800" x1="1024" />
            <wire x2="1040" y1="800" y2="832" x1="1040" />
            <wire x2="1376" y1="832" y2="832" x1="1040" />
        </branch>
        <branch name="Botao">
            <wire x2="2224" y1="640" y2="640" x1="2208" />
            <wire x2="2240" y1="640" y2="640" x1="2224" />
        </branch>
        <branch name="Taxa(10:0)">
            <wire x2="2240" y1="704" y2="704" x1="2224" />
        </branch>
        <branch name="preco_sem_taxa(17:0)">
            <wire x2="1776" y1="960" y2="960" x1="1760" />
            <wire x2="1920" y1="960" y2="960" x1="1776" />
        </branch>
        <instance x="2240" y="608" name="XLXI_55" orien="R0">
        </instance>
        <iomarker fontsize="28" x="2848" y="576" name="preco_com_taxa(17:0)" orien="R0" />
        <branch name="peso_sem_tara(11:0)">
            <wire x2="640" y1="736" y2="736" x1="608" />
        </branch>
        <iomarker fontsize="28" x="608" y="736" name="peso_sem_tara(11:0)" orien="R180" />
        <iomarker fontsize="28" x="2224" y="704" name="Taxa(10:0)" orien="R180" />
        <iomarker fontsize="28" x="2208" y="640" name="Botao" orien="R180" />
        <instance x="1376" y="800" name="XLXI_52" orien="R0">
        </instance>
        <iomarker fontsize="28" x="1920" y="960" name="preco_sem_taxa(17:0)" orien="R0" />
    </sheet>
</drawing>