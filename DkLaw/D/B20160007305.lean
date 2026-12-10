import DkLaw.Basic

namespace DkLaw.D.B20160007305
open DkLaw

def law : Law :=
  ⟨"B20160007305", "/eli/lta/2016/73", "BEKH",
   "Bekendtgørelse om forbud mod import, salg og eksport af kviksølv og kviksølvholdige produkter", "Kviksølvbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160007305
