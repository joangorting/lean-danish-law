import DkLaw.Basic

namespace DkLaw.D.B20150056105
open DkLaw

def law : Law :=
  ⟨"B20150056105", "/eli/lta/2015/561", "BEKH",
   "Bekendtgørelse om beregning og udbetaling af begravelseshjælp efter sundhedsloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 1", "1", 1⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 2", "1", 1⟩, ⟨"§ 14, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150056105
