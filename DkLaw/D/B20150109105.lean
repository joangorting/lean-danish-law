import DkLaw.Basic

namespace DkLaw.D.B20150109105
open DkLaw

def law : Law :=
  ⟨"B20150109105", "/eli/lta/2015/1091", "BEKH",
   "Bekendtgørelse om forretningsorden for bestyrelsen for Miljøteknologisk Udviklings- og Demonstrationsprogram og om sekretariatsbetjening af bestyrelsen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 5, []⟩ .leaf))) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 1, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 12, stk. 5", "5", 0⟩, ⟨"§ 12, stk. 5", "6", 0⟩, ⟨"§ 12, stk. 6", "5", 0⟩, ⟨"§ 12, stk. 6", "6", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150109105
