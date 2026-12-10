import DkLaw.Basic

namespace DkLaw.D.B20200212505
open DkLaw

def law : Law :=
  ⟨"B20200212505", "/eli/lta/2020/2125", "BEKH",
   "Bekendtgørelse for Grønland om regulering af gebyr for optagelse af digitalt fingeraftryk i forbindelse med udstedelse af pas", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4 b", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 4 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200212505
