import DkLaw.Basic

namespace DkLaw.D.B20130071805
open DkLaw

def law : Law :=
  ⟨"B20130071805", "/eli/lta/2013/718", "BEKH",
   "Bekendtgørelse om refusionsbeløb til lejer i udslusningsbolig", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 1⟩, ⟨"§ 1, stk. 1", "3", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 8", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130071805
