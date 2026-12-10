import DkLaw.Basic

namespace DkLaw.D.B19630038005
open DkLaw

def law : Law :=
  ⟨"B19630038005", "/eli/lta/1963/380", "BEKH",
   "Bekendtgørelse om eneretsbevilling til indvinding af salt (natriumklorid) ved opskylning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 8, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5", "6", 2⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 5", "15", 0⟩, ⟨"§ 6, stk. 6", "15", 0⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 9, stk. 3", "14", 3⟩, ⟨"§ 13, stk. 1", "6", 6⟩, ⟨"§ 13, stk. 2", "15", 0⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "6", 5⟩, ⟨"§ 15, stk. 1", "6", 6⟩, ⟨"§ 15, stk. 1", "13", 2⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19630038005
