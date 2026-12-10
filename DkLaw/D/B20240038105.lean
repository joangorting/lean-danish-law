import DkLaw.Basic

namespace DkLaw.D.B20240038105
open DkLaw

def law : Law :=
  ⟨"B20240038105", "/eli/lta/2024/381", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af internationale regnskabsstandarder IFRS for virksomheder omfattet af årsregnskabsloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 4, stk. 1", "17", 1⟩, ⟨"§ 4, stk. 1", "19", 2⟩, ⟨"§ 4, stk. 1", "19", 3⟩, ⟨"§ 4, stk. 1", "19", 4⟩, ⟨"§ 4, stk. 1", "20", 1⟩, ⟨"§ 4, stk. 1", "21", 1⟩, ⟨"§ 4, stk. 1", "21", 2⟩, ⟨"§ 4, stk. 1", "22", 3⟩, ⟨"§ 4, stk. 1", "23", 0⟩, ⟨"§ 4, stk. 1", "52 a", 0⟩, ⟨"§ 4, stk. 1", "53", 1⟩, ⟨"§ 4, stk. 1", "54", 0⟩, ⟨"§ 4, stk. 1", "67 a", 0⟩, ⟨"§ 4, stk. 1", "69", 3⟩, ⟨"§ 4, stk. 1", "78", 7⟩, ⟨"§ 4, stk. 1", "80", 0⟩, ⟨"§ 4, stk. 1", "86", 0⟩, ⟨"§ 4, stk. 1", "87", 1⟩, ⟨"§ 4, stk. 1", "87 a", 0⟩, ⟨"§ 4, stk. 1", "94", 0⟩, ⟨"§ 4, stk. 1", "94 b", 0⟩, ⟨"§ 4, stk. 1", "95 a", 0⟩, ⟨"§ 4, stk. 1", "96", 1⟩, ⟨"§ 4, stk. 1", "97", 0⟩, ⟨"§ 4, stk. 1", "98 a", 0⟩, ⟨"§ 4, stk. 2", "5", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "101", 1⟩, ⟨"§ 7, stk. 3", "41", 3⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 16", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 17", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 23", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 52 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 53", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 54", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 67 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 69", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 78", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 80", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 86", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 87", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 87 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 94", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 94 b", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 95 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 96", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 97", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 98 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 101", "missing_para"⟩, ⟨"§ 7, stk. 3", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240038105
