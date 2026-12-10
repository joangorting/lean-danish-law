import DkLaw.Basic

namespace DkLaw.D.B20230109805
open DkLaw

def law : Law :=
  ⟨"B20230109805", "/eli/lta/2023/1098", "BEKH",
   "Bekendtgørelse om udpegning og administration af internationale naturbeskyttelsesområder samt beskyttelse af visse arter", "Habitatbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 13, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 4", "6", 0⟩, ⟨"§ 1, stk. 4", "11", 0⟩, ⟨"§ 1, stk. 5", "4", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "7", 0⟩, ⟨"§ 6, stk. 5", "8", 0⟩, ⟨"§ 7, stk. 2", "8", 5⟩, ⟨"§ 7, stk. 2", "11", 3⟩, ⟨"§ 7, stk. 2", "15", 1⟩, ⟨"§ 7, stk. 2", "16", 1⟩, ⟨"§ 7, stk. 2", "17", 1⟩, ⟨"§ 7, stk. 2", "18", 1⟩, ⟨"§ 7, stk. 2", "19", 1⟩, ⟨"§ 7, stk. 5", "6", 0⟩, ⟨"§ 7, stk. 5", "8", 1⟩, ⟨"§ 7, stk. 5", "9", 4⟩, ⟨"§ 7, stk. 6", "27", 3⟩, ⟨"§ 7, stk. 11", "30", 1⟩, ⟨"§ 7, stk. 11", "30", 2⟩, ⟨"§ 7, stk. 11", "30", 3⟩, ⟨"§ 7, stk. 12", "10", 1⟩, ⟨"§ 7, stk. 12", "11", 1⟩, ⟨"§ 7, stk. 12", "12", 1⟩, ⟨"§ 7, stk. 12", "13", 1⟩, ⟨"§ 7, stk. 12", "14", 1⟩, ⟨"§ 7, stk. 12", "15", 1⟩, ⟨"§ 7, stk. 12", "15", 2⟩, ⟨"§ 7, stk. 12", "15", 3⟩, ⟨"§ 7, stk. 12", "16", 2⟩, ⟨"§ 7, stk. 12", "17", 2⟩, ⟨"§ 7, stk. 12", "19", 0⟩, ⟨"§ 7, stk. 12", "20", 0⟩, ⟨"§ 7, stk. 12", "37", 2⟩, ⟨"§ 7, stk. 13", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 4", "6", 0⟩, ⟨"§ 8, stk. 5", "6", 0⟩, ⟨"§ 8, stk. 6", "6", 0⟩, ⟨"§ 8, stk. 7", "6", 0⟩, ⟨"§ 8, stk. 8", "6", 0⟩, ⟨"§ 9, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 2⟩, ⟨"§ 9, stk. 6", "9", 3⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 15", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 18", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 19", "missing_para"⟩, ⟨"§ 7, stk. 6", "§ 27", "missing_para"⟩, ⟨"§ 7, stk. 11", "§ 30", "missing_para"⟩, ⟨"§ 7, stk. 11", "§ 30", "missing_para"⟩, ⟨"§ 7, stk. 11", "§ 30", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 13", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 14", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 15", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 15", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 15", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 16", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 17", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 19", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 20", "missing_para"⟩, ⟨"§ 7, stk. 12", "§ 37", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230109805
