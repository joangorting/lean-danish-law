import DkLaw.Basic

namespace DkLaw.D.B19950076405
open DkLaw

def law : Law :=
  ⟨"B19950076405", "/eli/lta/1995/764", "BEKH",
   "Bekendtgørelse om erhvervelse af fast ejendom for så vidt angår visse EF-statsborgere og EF-selskaber samt visse personer og selskaber fra lande, der har tiltrådt aftalen om Det Europæiske Økonomiske ", "Erhvervelsesbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950076405
