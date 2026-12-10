import DkLaw.Basic
import DkLaw.D.A20100052930
import DkLaw.D.A20120010129
import DkLaw.D.A20230034629
import DkLaw.D.A20250033129

namespace DkLaw.C.A20130060030
open DkLaw

def extRefs_A20100052930_0 : List ExtParaRef := [⟨"§ 18", "A20100052930", "17", 0⟩, ⟨"§ 20", "A20100052930", "19", 0⟩]
def expectedExtFaults_A20100052930_0 : List ParaFault := []
theorem ext_verified_A20100052930_0 : checkExtParaRefsTo DkLaw.D.A20100052930.law extRefs_A20100052930_0 = expectedExtFaults_A20100052930_0 := by decide +kernel

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230034629", "20", 1⟩, ⟨"§ 2, stk. 1", "A20230034629", "20", 2⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250033129", "140", 0⟩, ⟨"§ 14, stk. 2", "A20250033129", "141", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.A20130060030
