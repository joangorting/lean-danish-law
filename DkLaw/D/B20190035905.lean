import DkLaw.Basic

namespace DkLaw.D.B20190035905
open DkLaw

def law : Law :=
  ⟨"B20190035905", "/eli/lta/2019/359", "BEKH",
   "Bekendtgørelse om information og samtykke i forbindelse med behandling og ved videregivelse og indhentning af helbredsoplysninger m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 4, stk. 3", "6", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 7, stk. 1", "2", 5⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "10", 0⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 3", "42 d", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 3", "§ 42 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190035905
