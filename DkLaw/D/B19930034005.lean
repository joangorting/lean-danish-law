import DkLaw.Basic

namespace DkLaw.D.B19930034005
open DkLaw

def law : Law :=
  ⟨"B19930034005", "/eli/lta/1993/340", "BEKH",
   "Bekendtgørelse om drift og tilsyn med ungdomsboliger, der er opført med statsstøtte (lejefastsættelse, regnskaber, revision og tilsyn).", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 7, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "18", 0⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "5", 2⟩, ⟨"§ 10, stk. 3", "2", 0⟩, ⟨"§ 10, stk. 3", "5", 0⟩, ⟨"§ 11, stk. 1", "2", 4⟩, ⟨"§ 11, stk. 2", "2", 6⟩, ⟨"§ 11, stk. 2", "2", 7⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "3", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 5", "15", 1⟩, ⟨"§ 23, stk. 2", "3", 0⟩, ⟨"§ 23, stk. 4", "9", 6⟩, ⟨"§ 23, stk. 4", "6", 3⟩, ⟨"§ 23, stk. 4", "6", 1⟩, ⟨"§ 23, stk. 4", "4", 1⟩, ⟨"§ 23, stk. 4", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 23, stk. 4", "§ 9, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930034005
