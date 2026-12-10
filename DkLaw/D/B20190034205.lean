import DkLaw.Basic

namespace DkLaw.D.B20190034205
open DkLaw

def law : Law :=
  ⟨"B20190034205", "/eli/lta/2019/342", "BEKH",
   "Bekendtgørelse om betingelser for at tildele fiskeritilladelser til foreninger med formål at oplyse og udbrede viden om lokalt kystfiskeri i Danmark", "Foreningsfartøjsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190034205
