import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20240133529
import DkLaw.D.A20250101729
import DkLaw.D.A20250109730

namespace DkLaw.C.B20260063705
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20160117829", "16", 1⟩, ⟨"§ 16, stk. 1", "A20160117829", "16 a", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240092729", "36", 0⟩, ⟨"§ 2, stk. 2", "A20240092729", "38", 0⟩, ⟨"§ 2, stk. 2", "A20240092729", "42", 0⟩, ⟨"§ 2, stk. 2", "A20240092729", "44", 0⟩, ⟨"§ 2, stk. 2", "A20240092729", "50", 5⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 12", "A20240114929", "26", 0⟩, ⟨"§ 12", "A20240114929", "27", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240133529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240133529", "8", 2⟩]
def expectedExtFaults_A20240133529_0 : List ParaFault := []
theorem ext_verified_A20240133529_0 : checkExtParaRefsTo DkLaw.D.A20240133529.law extRefs_A20240133529_0 = expectedExtFaults_A20240133529_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 10", "A20250101729", "27", 0⟩, ⟨"§ 10", "A20250101729", "29", 0⟩, ⟨"§ 10", "A20250101729", "29 g", 0⟩, ⟨"§ 10", "A20250101729", "29 h", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

end DkLaw.C.B20260063705
