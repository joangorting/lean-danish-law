import DkLaw.Basic

namespace DkLaw.D.B20090123305
open DkLaw

def law : Law :=
  ⟨"B20090123305", "/eli/lta/2009/1233", "BEKH",
   "Bekendtgørelse om pristalsreguleret alderdomsforsikring i forsikringsselskaber", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 7, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 9, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "8", 1⟩, ⟨"§ 3, stk. 1", "8", 2⟩, ⟨"§ 3, stk. 1", "8", 3⟩, ⟨"§ 6, stk. 3", "8", 1⟩, ⟨"§ 6, stk. 3", "8", 2⟩, ⟨"§ 6, stk. 3", "8", 3⟩, ⟨"§ 6, stk. 4", "14", 3⟩, ⟨"§ 6, stk. 9", "6", 4⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "6", 9⟩, ⟨"§ 8, stk. 5", "10", 0⟩, ⟨"§ 8, stk. 6", "5", 0⟩, ⟨"§ 8, stk. 6", "6", 6⟩, ⟨"§ 8, stk. 6", "6", 7⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "6", 6⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 2", "6", 9⟩, ⟨"§ 13, stk. 2", "7", 2⟩, ⟨"§ 14, stk. 4", "15", 0⟩, ⟨"§ 14, stk. 6", "14", 5⟩, ⟨"§ 14, stk. 7", "13", 2⟩, ⟨"§ 15", "14", 4⟩, ⟨"§ 19", "12", 1⟩, ⟨"§ 19", "12", 2⟩, ⟨"§ 19", "12", 3⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 1", "18", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 2", "22", 0⟩, ⟨"§ 24", "23", 2⟩, ⟨"§ 24", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090123305
