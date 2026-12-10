import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229
import DkLaw.D.B20230066805

namespace DkLaw.C.B20140142505
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1", "A20250154129", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20250154129", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "26", 5⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154229", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 31, stk. 8", "A20260043229", "128", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20230066805_0 : List ExtParaRef := [⟨"§ 31, stk. 4", "B20230066805", "17", 1⟩, ⟨"§ 31, stk. 8", "B20230066805", "24", 1⟩]
def expectedExtFaults_B20230066805_0 : List ParaFault := []
theorem ext_verified_B20230066805_0 : checkExtParaRefsTo DkLaw.D.B20230066805.law extRefs_B20230066805_0 = expectedExtFaults_B20230066805_0 := by decide +kernel

end DkLaw.C.B20140142505
