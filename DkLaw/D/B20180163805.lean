import DkLaw.Basic

namespace DkLaw.D.B20180163805
open DkLaw

def law : Law :=
  ⟨"B20180163805", "/eli/lta/2018/1638", "BEKH",
   "Bekendtgørelse for Grønland om regulering af beløb i henhold til anordning om ikrafttræden for Grønland af udlændingeloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "11", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180163805
