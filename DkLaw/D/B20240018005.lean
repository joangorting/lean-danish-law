import DkLaw.Basic

namespace DkLaw.D.B20240018005
open DkLaw

def law : Law :=
  ⟨"B20240018005", "/eli/lta/2024/180", "BEKH",
   "Bekendtgørelse for Grønland om opgørelse af risikoeksponeringer, kapitalgrundlag og solvensbehov", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 8, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "32", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "32", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 7", "11", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "6", 1⟩, ⟨"§ 14, stk. 1", "6", 2⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 4", "§ 32", "missing_para"⟩, ⟨"§ 11, stk. 5", "§ 32", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240018005
