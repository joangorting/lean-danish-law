import DkLaw.Basic

namespace DkLaw.D.B20050123305
open DkLaw

def law : Law :=
  ⟨"B20050123305", "/eli/lta/2005/1233", "BEKH",
   "Bekendtgørelse om naturlægemidler og traditionelle plantelægemidler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 15", "9", 3⟩, ⟨"§ 15", "9", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 1", "19", 2⟩, ⟨"§ 22, stk. 2", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050123305
