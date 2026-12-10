import DkLaw.Basic

namespace DkLaw.D.B20140015605
open DkLaw

def law : Law :=
  ⟨"B20140015605", "/eli/lta/2014/156", "BEKH",
   "Bekendtgørelse for Færøerne om risikomærkning af investeringsprodukter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 2", "3", 2⟩, ⟨"§ 5, stk. 2", "3", 3⟩, ⟨"§ 6, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140015605
