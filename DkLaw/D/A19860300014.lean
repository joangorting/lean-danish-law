import DkLaw.Basic

namespace DkLaw.D.A19860300014
open DkLaw

def law : Law :=
  ⟨"A19860300014", "/eli/retsinfo/1986/3000", "DSKH",
   "Datasammenskrivning af Lov om begrænsning af lønstigninger og om ændring af takt- og dyrtidsregulering m.v. (Lønstoploven) (Lønbegrænsningsloven)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 10", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19860300014
