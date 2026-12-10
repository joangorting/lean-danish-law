import DkLaw.Basic

namespace DkLaw.D.B20150155505
open DkLaw

def law : Law :=
  ⟨"B20150155505", "/eli/lta/2015/1555", "BEKH",
   "Bekendtgørelse om offentlig fiskeauktion", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 5, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 3", "4", 2⟩, ⟨"§ 7, stk. 3", "4", 3⟩, ⟨"§ 7, stk. 4", "6", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 5", "27", 0⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 13, stk. 3", "14", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "1", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 18, stk. 1", "1", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 21, stk. 1", "1", 1⟩, ⟨"§ 21, stk. 2", "18", 0⟩, ⟨"§ 22, stk. 1", "1", 1⟩, ⟨"§ 23, stk. 3", "12", 2⟩, ⟨"§ 24, stk. 1", "1", 1⟩, ⟨"§ 28, stk. 1", "1", 3⟩, ⟨"§ 28, stk. 1", "1", 4⟩, ⟨"§ 28, stk. 1", "4", 3⟩, ⟨"§ 28, stk. 1", "9", 0⟩, ⟨"§ 28, stk. 1", "11", 1⟩, ⟨"§ 28, stk. 1", "12", 1⟩, ⟨"§ 28, stk. 1", "12", 2⟩, ⟨"§ 28, stk. 1", "12", 3⟩, ⟨"§ 28, stk. 1", "13", 3⟩, ⟨"§ 28, stk. 1", "14", 2⟩, ⟨"§ 28, stk. 1", "14", 3⟩, ⟨"§ 28, stk. 1", "15", 0⟩, ⟨"§ 28, stk. 1", "17", 0⟩, ⟨"§ 28, stk. 1", "18", 1⟩, ⟨"§ 28, stk. 1", "19", 2⟩, ⟨"§ 28, stk. 1", "20", 1⟩, ⟨"§ 28, stk. 1", "22", 0⟩, ⟨"§ 28, stk. 1", "24", 1⟩, ⟨"§ 28, stk. 1", "24", 2⟩, ⟨"§ 28, stk. 1", "25", 0⟩, ⟨"§ 28, stk. 1", "19", 1⟩, ⟨"§ 28, stk. 1", "24", 4⟩, ⟨"§ 28, stk. 1", "26", 2⟩, ⟨"§ 29, stk. 2", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150155505
