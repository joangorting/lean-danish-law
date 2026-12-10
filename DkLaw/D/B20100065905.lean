import DkLaw.Basic

namespace DkLaw.D.B20100065905
open DkLaw

def law : Law :=
  ⟨"B20100065905", "/eli/lta/2010/659", "BEKH",
   "Bekendtgørelse om afholdelse af motorløb på bane", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 2", "3", 3⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 16", "3", 2⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 16", "13", 1⟩, ⟨"§ 16", "13", 5⟩, ⟨"§ 16", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100065905
