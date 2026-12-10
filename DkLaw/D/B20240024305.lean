import DkLaw.Basic

namespace DkLaw.D.B20240024305
open DkLaw

def law : Law :=
  ⟨"B20240024305", "/eli/lta/2024/243", "BEKH",
   "Bekendtgørelse om forsøg med undervisning med henblik på erhvervelse af kørekort på grundforløbets 2. del på visse transportuddannelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 5, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240024305
