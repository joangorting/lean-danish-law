import DkLaw.Basic

namespace DkLaw.D.A19861105014
open DkLaw

def law : Law :=
  ⟨"A19861105014", "/eli/retsinfo/1986/11050", "DSKH",
   "Datasammenskrivning af lov om tillæg til lov nr. 259 af 1. juni 1945 om tillæg til borgerlig straffelov angående forræderi og anden landsskadelig virksomhed.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "6", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 2", "2", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 11", "2", 0⟩, ⟨"§ 11", "5", 2⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 18", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11", "§ 5, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19861105014
