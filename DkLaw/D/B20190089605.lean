import DkLaw.Basic

namespace DkLaw.D.B20190089605
open DkLaw

def law : Law :=
  ⟨"B20190089605", "/eli/lta/2019/896", "BEKH",
   "Bekendtgørelse om tilslutning til Center for Cybersikkerheds netsikkerhedstjeneste", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 8, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 6", "1", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "2", 6⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190089605
