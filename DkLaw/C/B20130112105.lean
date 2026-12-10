import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240014729
import DkLaw.D.A20250100129

namespace DkLaw.C.B20130112105
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "21", 7⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20240014729", "51 a", 2⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250100129", "16", 0⟩, ⟨"§ 7, stk. 1", "A20250100129", "16", 0⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20130112105
