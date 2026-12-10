import DkLaw.Basic

namespace DkLaw.D.B20230086105
open DkLaw

def law : Law :=
  ⟨"B20230086105", "/eli/lta/2023/861", "BEKH",
   "Bekendtgørelse for Grønland om folkeregistrering m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "12", 0⟩, ⟨"§ 7, stk. 3", "13", 0⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 10, stk. 4", "12", 0⟩, ⟨"§ 12", "7", 2⟩, ⟨"§ 12", "10", 2⟩, ⟨"§ 12", "10", 4⟩, ⟨"§ 13", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230086105
