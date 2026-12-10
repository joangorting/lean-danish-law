import DkLaw.Basic

namespace DkLaw.D.B19970075205
open DkLaw

def law : Law :=
  ⟨"B19970075205", "/eli/lta/1997/752", "BEKH",
   "Bekendtgørelse om autorisation og sikkerhedsstillelse m.v. ved udøvelse af inkassovirksomhed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 15", "12", 1⟩, ⟨"§ 15", "12", 2⟩, ⟨"§ 15", "12", 3⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "29", 0⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 17, stk. 1", "10", 3⟩, ⟨"§ 17, stk. 1", "10", 4⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 1", "12", 1⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 15", "§ 29", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970075205
