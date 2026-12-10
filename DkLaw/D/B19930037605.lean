import DkLaw.Basic

namespace DkLaw.D.B19930037605
open DkLaw

def law : Law :=
  ⟨"B19930037605", "/eli/lta/1993/376", "BEKH",
   "Bekendtgørelse om importordning for konserves af visse arter af tunfisk, bonit og sardin (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 2⟩, ⟨"§ 4", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930037605
