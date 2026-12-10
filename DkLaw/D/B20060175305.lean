import DkLaw.Basic

namespace DkLaw.D.B20060175305
open DkLaw

def law : Law :=
  ⟨"B20060175305", "/eli/lta/2006/1753", "BEKH",
   "Bekendtgørelse om regnskabsaflæggelse for og revision af tilskud til støtte af ungdomsformål", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6 c", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "14", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 5", "3", 1⟩, ⟨"§ 4, stk. 6", "3", 1⟩, ⟨"§ 5, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 1", "15", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 3", "8", 2⟩, ⟨"§ 6, stk. 3", "11", 0⟩, ⟨"§ 6, stk. 3", "12", 0⟩, ⟨"§ 6, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 2", "6", 1⟩, ⟨"§ 15, stk. 3", "4", 2⟩, ⟨"§ 15, stk. 3", "4", 3⟩, ⟨"§ 15, stk. 3", "4", 4⟩, ⟨"§ 16, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 6 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060175305
