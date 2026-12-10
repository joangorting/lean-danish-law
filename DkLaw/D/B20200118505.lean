import DkLaw.Basic

namespace DkLaw.D.B20200118505
open DkLaw

def law : Law :=
  ⟨"B20200118505", "/eli/lta/2020/1185", "BEKH",
   "Bekendtgørelse om valgret og valgbarhed ved flytning mellem menighedsrådskredse i et pastorat og ved oprettelse af nye flersognspastorater, flytning til flersognspastorater eller ændringer i flersogns", "",
   (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 7", "1", 4⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 2", "1", 5⟩, ⟨"§ 3, stk. 3", "1", 4⟩, ⟨"§ 3, stk. 3", "1", 5⟩, ⟨"§ 3, stk. 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200118505
