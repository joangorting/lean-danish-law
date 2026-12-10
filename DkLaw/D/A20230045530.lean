import DkLaw.Basic

namespace DkLaw.D.A20230045530
open DkLaw

def law : Law :=
  ⟨"A20230045530", "/eli/lta/2023/455", "LOVH",
   "Lov om en ekstra økonomisk støtte til modtagere af ældrecheck og engangsbeløb til uddannelsessøgende, der modtager stipendium som tillæg på grund af en funktionsnedsættelse eller som enlige forsørgere", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 4", "4", 0⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "5", 3⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 4", "5", 3⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 3", "1", 0⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 4", "1", 0⟩, ⟨"§ 9, stk. 4", "4", 0⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230045530
