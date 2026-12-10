import DkLaw.Basic

namespace DkLaw.D.B20210200705
open DkLaw

def law : Law :=
  ⟨"B20210200705", "/eli/lta/2021/2007", "BEKH",
   "Bekendtgørelse om tilskud til ydelser forbundet med et patenteringsforløb (Patentvoucherordningen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 2", "5", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210200705
