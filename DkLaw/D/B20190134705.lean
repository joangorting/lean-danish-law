import DkLaw.Basic

namespace DkLaw.D.B20190134705
open DkLaw

def law : Law :=
  ⟨"B20190134705", "/eli/lta/2019/1347", "BEKH",
   "Bekendtgørelse for Færøerne om afviklingsplanlægning og afviklingsberedskab", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 7, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 4", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "243 a", 0⟩, ⟨"§ 10, stk. 3", "1", 1⟩, ⟨"§ 11, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 3", "243 a", 0⟩, ⟨"§ 12, stk. 4", "1", 1⟩, ⟨"§ 13, stk. 3", "1", 1⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "8", 0⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "1", 1⟩, ⟨"§ 14, stk. 6", "1", 1⟩, ⟨"§ 14, stk. 6", "8", 0⟩, ⟨"§ 14, stk. 7", "14", 6⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 1", "10", 2⟩, ⟨"§ 15, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 1", "12", 1⟩, ⟨"§ 15, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 1", "13", 2⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 4⟩, ⟨"§ 15, stk. 1", "14", 6⟩, ⟨"§ 15, stk. 1", "14", 7⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 2", "§ 243 a", "missing_para"⟩, ⟨"§ 12, stk. 3", "§ 243 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190134705
