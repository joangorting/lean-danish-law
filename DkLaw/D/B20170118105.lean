import DkLaw.Basic

namespace DkLaw.D.B20170118105
open DkLaw

def law : Law :=
  ⟨"B20170118105", "/eli/lta/2017/1181", "BEKH",
   "Bekendtgørelse om distributionstilskud til visse periodiske blade og tidsskrifter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 10, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 3", "6", 8⟩, ⟨"§ 8, stk. 1", "6", 10⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170118105
