import DkLaw.Basic

namespace DkLaw.D.B20200115905
open DkLaw

def law : Law :=
  ⟨"B20200115905", "/eli/lta/2020/1159", "BEKH",
   "Bekendtgørelse om programvirksomhed på grundlag af registrering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 3", "2", 3⟩, ⟨"§ 3", "2", 4⟩, ⟨"§ 3", "2", 5⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "9 a", 0⟩, ⟨"§ 6, stk. 1", "47", 1⟩, ⟨"§ 6, stk. 1", "47", 2⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 2", "2", 2⟩, ⟨"§ 6, stk. 2", "2", 3⟩, ⟨"§ 6, stk. 2", "2", 4⟩, ⟨"§ 6, stk. 2", "2", 5⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 4", "2", 0⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "42", 0⟩, ⟨"§ 20", "39", 4⟩, ⟨"§ 21", "50 a", 1⟩, ⟨"§ 21", "50 a", 2⟩, ⟨"§ 21", "50 a", 3⟩, ⟨"§ 22, stk. 1", "93", 1⟩, ⟨"§ 23, stk. 3", "6", 3⟩, ⟨"§ 23, stk. 4", "10", 0⟩, ⟨"§ 23, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 9 a", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 19, stk. 1", "§ 42", "missing_para"⟩, ⟨"§ 20", "§ 39", "missing_para"⟩, ⟨"§ 21", "§ 50 a", "missing_para"⟩, ⟨"§ 21", "§ 50 a", "missing_para"⟩, ⟨"§ 21", "§ 50 a", "missing_para"⟩, ⟨"§ 22, stk. 1", "§ 93", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200115905
