import DkLaw.Basic

namespace DkLaw.D.B20240078405
open DkLaw

def law : Law :=
  ⟨"B20240078405", "/eli/lta/2024/784", "BEKH",
   "Bekendtgørelse for Færøerne om iværksættelse af fængselsstraf, forvaring og forvandlingsstraf for bøde i fængsel eller arresthus (iværksættelsesbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 1", "24", 2⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 8, stk. 1", "10", 2⟩, ⟨"§ 8, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 2", "4", 3⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 4", "8", 2⟩, ⟨"§ 10, stk. 4", "8", 3⟩, ⟨"§ 11, stk. 2", "266", 0⟩, ⟨"§ 11, stk. 2", "266 a", 0⟩, ⟨"§ 11, stk. 2", "288", 0⟩, ⟨"§ 11, stk. 4", "9", 0⟩, ⟨"§ 11, stk. 5", "8", 2⟩, ⟨"§ 11, stk. 5", "8", 3⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 2", "1", 0⟩, ⟨"§ 18, stk. 2", "2", 0⟩, ⟨"§ 20, stk. 2", "3", 2⟩, ⟨"§ 21, stk. 2", "3", 2⟩, ⟨"§ 23, stk. 3", "19", 0⟩, ⟨"§ 23, stk. 4", "14", 1⟩, ⟨"§ 23, stk. 4", "14", 2⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 24, stk. 2", "266", 0⟩, ⟨"§ 24, stk. 2", "266 a", 0⟩, ⟨"§ 24, stk. 2", "288", 0⟩, ⟨"§ 26", "11", 0⟩, ⟨"§ 27, stk. 1", "28", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 29, stk. 2", "6", 1⟩, ⟨"§ 29, stk. 2", "11", 2⟩, ⟨"§ 29, stk. 2", "24", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 2", "§ 266", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 266 a", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 288", "missing_para"⟩, ⟨"§ 24, stk. 2", "§ 266", "missing_para"⟩, ⟨"§ 24, stk. 2", "§ 266 a", "missing_para"⟩, ⟨"§ 24, stk. 2", "§ 288", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240078405
