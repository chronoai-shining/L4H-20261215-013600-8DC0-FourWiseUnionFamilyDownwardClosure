# Downward closure preserves covering and the four-wise union property

## Original statement

For a covering four-wise union family, adjoining every subset of every member gives a downward-closed, covering four-wise union family. The degree of each point weakly increases.

## Source or original work

Peter Frankl and Jian Wang use downward closure to reduce the minimum-degree bound to downward-closed families in the elementary part of the proof.

## Definitions and assumptions

The ground set is finite. Four-wise union means that the union of each ordered choice of four members, allowing repeats, misses a ground point. The degree of a point counts the members containing it.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

The Minimum Degree of Four-wise Union Families

https://arxiv.org/pdf/2612.09658v1

File SHA-256: 8ea0b08f718add929d01346db26b05f2f97e18e9dbec32cada4c351dac46649c

Section 2, paragraph before Definition 2.2, page 2

Since for $G\subset F\in\mathcal{F}$ adding $G$ to $\mathcal{F}$ does not alter these properties we may assume that $\mathcal{F}$ is a downset, that is, $G\subset F\in\mathcal{F}$ always implies $G\in\mathcal{F}$.
