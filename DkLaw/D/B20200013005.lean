import DkLaw.Basic

namespace DkLaw.D.B20200013005
open DkLaw

def law : Law :=
  ⟨"B20200013005", "/eli/lta/2020/130", "BEKH",
   "Bekendtgørelse for Grønland om Afviklingsformuen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 8, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 9, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 10, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "13", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 3", "12", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 4", "12", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 5, stk. 8", "5", 5⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9, stk. 7", "4", 0⟩, ⟨"§ 9, stk. 7", "9", 1⟩, ⟨"§ 9, stk. 7", "9", 2⟩, ⟨"§ 9, stk. 7", "9", 3⟩, ⟨"§ 9, stk. 7", "9", 4⟩, ⟨"§ 9, stk. 7", "9", 5⟩, ⟨"§ 9, stk. 7", "9", 6⟩, ⟨"§ 9, stk. 8", "4", 0⟩, ⟨"§ 9, stk. 8", "8", 0⟩, ⟨"§ 9, stk. 8", "13", 0⟩, ⟨"§ 9, stk. 8", "5", 0⟩, ⟨"§ 9, stk. 9", "4", 1⟩, ⟨"§ 9, stk. 10", "4", 1⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 2", "13", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "16", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 6", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 2⟩, ⟨"§ 13, stk. 6", "13", 3⟩, ⟨"§ 14, stk. 1", "6", 1⟩, ⟨"§ 14, stk. 2", "6", 1⟩, ⟨"§ 15, stk. 2", "3", 2⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 2", "8", 0⟩, ⟨"§ 17, stk. 2", "12", 1⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 19, stk. 1", "13", 4⟩, ⟨"§ 19, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200013005
