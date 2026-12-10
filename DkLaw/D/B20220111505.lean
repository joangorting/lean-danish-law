import DkLaw.Basic

namespace DkLaw.D.B20220111505
open DkLaw

def law : Law :=
  ⟨"B20220111505", "/eli/lta/2022/1115", "BEKH",
   "Bekendtgørelse om førtidig udbetaling af feriemidler ved en ansøgningsrunde i 2021", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 1", "2", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 12, stk. 3", "17 a", 1⟩, ⟨"§ 13, stk. 3", "11", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 3", "§ 17 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220111505
