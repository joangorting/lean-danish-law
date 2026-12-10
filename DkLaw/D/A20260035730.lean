import DkLaw.Basic

namespace DkLaw.D.A20260035730
open DkLaw

def law : Law :=
  ⟨"A20260035730", "/eli/lta/2026/357", "LOVH",
   "Lov om engangsbeløb til modtagere af forsørgelsesydelser, folkepension, børne- og ungeydelse og uddannelsesstøtte m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "16", 0⟩, ⟨"§ 1", "25 a", 0⟩, ⟨"§ 1", "123", 0⟩, ⟨"§ 1", "124", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 4⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "4", 4⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 3", "7", 5⟩, ⟨"§ 7, stk. 4", "1", 0⟩, ⟨"§ 7, stk. 4", "7", 5⟩, ⟨"§ 7, stk. 5", "1", 0⟩, ⟨"§ 7, stk. 5", "4", 0⟩, ⟨"§ 7, stk. 5", "2", 0⟩, ⟨"§ 7, stk. 5", "3", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 3", "1", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "1", 0⟩, ⟨"§ 8, stk. 4", "4", 0⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "2", 3⟩, ⟨"§ 9, stk. 1", "9", 5⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 3", "1", 0⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 3", "11", 1⟩, ⟨"§ 9, stk. 4", "1", 0⟩, ⟨"§ 9, stk. 5", "2", 1⟩, ⟨"§ 9, stk. 5", "2", 3⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "4", 3⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 3", "1", 0⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 11, stk. 3", "9", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 2", "4", 0⟩, ⟨"§ 14", "1", 0⟩, ⟨"§ 14", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 25 a", "missing_para"⟩, ⟨"§ 1", "§ 123", "missing_para"⟩, ⟨"§ 1", "§ 124", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260035730
