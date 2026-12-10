import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20200086930

namespace DkLaw.C.B20200200405
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20120010129", "6", 0⟩, ⟨"§ 14, stk. 1", "A20120010129", "4", 0⟩, ⟨"§ 14, stk. 3", "A20120010129", "12", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20200086930_0 : List ExtParaRef := [⟨"§ 1", "A20200086930", "2", 0⟩, ⟨"§ 15", "A20200086930", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20200086930", "13", 0⟩]
def expectedExtFaults_A20200086930_0 : List ParaFault := []
theorem ext_verified_A20200086930_0 : checkExtParaRefsTo DkLaw.D.A20200086930.law extRefs_A20200086930_0 = expectedExtFaults_A20200086930_0 := by decide +kernel

end DkLaw.C.B20200200405
