import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20230118129
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.B20260058405

namespace DkLaw.C.B20260000405
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 12", "A20170100229", "8", 0⟩, ⟨"§ 12", "A20170100229", "2 b", 0⟩, ⟨"§ 12", "A20170100229", "2 a", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230118129", "5", 0⟩, ⟨"§ 1, stk. 1", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20260068029", "11", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 2", "A20260079329", "74 a", 2⟩, ⟨"§ 17", "A20260079329", "10 f", 0⟩, ⟨"§ 17", "A20260079329", "10 h", 0⟩, ⟨"§ 17", "A20260079329", "17", 0⟩, ⟨"§ 17", "A20260079329", "18", 0⟩, ⟨"§ 21, stk. 1", "A20260079329", "74 e", 0⟩, ⟨"§ 21, stk. 2", "A20260079329", "74 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "74 d", 5⟩, ⟨"Indledning (hjemmel)", "A20260079329", "74 e", 8⟩, ⟨"Indledning (hjemmel)", "A20260079329", "74 e", 9⟩, ⟨"Indledning (hjemmel)", "A20260079329", "109 a", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2", "A20260080829", "47", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20260058405_0 : List ExtParaRef := [⟨"§ 16", "B20260058405", "3", 4⟩]
def expectedExtFaults_B20260058405_0 : List ParaFault := []
theorem ext_verified_B20260058405_0 : checkExtParaRefsTo DkLaw.D.B20260058405.law extRefs_B20260058405_0 = expectedExtFaults_B20260058405_0 := by decide +kernel

end DkLaw.C.B20260000405
