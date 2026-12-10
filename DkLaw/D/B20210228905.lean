import DkLaw.Basic

namespace DkLaw.D.B20210228905
open DkLaw

def law : Law :=
  ⟨"B20210228905", "/eli/lta/2021/2289", "BEKH",
   "Bekendtgørelse om forretningsorden for vurderingsankenævn", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 5, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 11, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 5, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 4, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 12, stk. 2", "6", 1⟩, ⟨"§ 15", "19", 0⟩, ⟨"§ 15", "16", 0⟩, ⟨"§ 15", "20", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 2", "4", 2⟩, ⟨"§ 17, stk. 3", "4", 4⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 3", "3", 0⟩, ⟨"§ 18, stk. 3", "4", 4⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 3", "23", 4⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 4", "23", 4⟩, ⟨"§ 20, stk. 8", "16", 1⟩, ⟨"§ 20, stk. 10", "4", 4⟩, ⟨"§ 23, stk. 1", "23", 3⟩, ⟨"§ 23, stk. 2", "23", 3⟩, ⟨"§ 25, stk. 2", "24", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 28, stk. 4", "26", 3⟩, ⟨"§ 28, stk. 4", "28", 1⟩, ⟨"§ 28, stk. 4", "28", 2⟩, ⟨"§ 28, stk. 4", "28", 3⟩, ⟨"§ 29, stk. 3", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210228905
