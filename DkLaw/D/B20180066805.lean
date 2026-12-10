import DkLaw.Basic

namespace DkLaw.D.B20180066805
open DkLaw

def law : Law :=
  ⟨"B20180066805", "/eli/lta/2018/668", "BEKH",
   "Bekendtgørelse om kriterier for bevilling af pension før folkepensionsalderen til tidligere medlemmer af Folketinget på grundlag af særlige helbredsmæssige, økonomiske og sociale forhold i øvrigt", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 2, stk. 5", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180066805
