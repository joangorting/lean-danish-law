import DkLaw.Basic

namespace DkLaw.D.B20260088105
open DkLaw

def law : Law :=
  ⟨"B20260088105", "/eli/lta/2026/881", "BEKH",
   "Bekendtgørelse om forsøg med udvidede adgangsveje til grundforløbets 2. del på erhvervsuddannelser for elever fra forberedende grunduddannelse og frie fagskoler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 3", "1", 3⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 3", "1", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 2", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260088105
