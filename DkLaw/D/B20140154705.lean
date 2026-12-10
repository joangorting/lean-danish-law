import DkLaw.Basic

namespace DkLaw.D.B20140154705
open DkLaw

def law : Law :=
  ⟨"B20140154705", "/eli/lta/2014/1547", "BEKH",
   "Bekendtgørelse om orientering af pensionskassemedlemmer og forsikringskunder m.v. om muligheder og rettigheder i tilknytning til pensions- eller forsikringsordninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140154705
