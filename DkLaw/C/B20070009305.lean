import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.B20120135805

namespace DkLaw.C.B20070009305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "60", 3⟩, ⟨"§ 2", "A20230033929", "39", 1⟩, ⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 4, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 4, stk. 1", "A20230033929", "39", 2⟩, ⟨"§ 4, stk. 1", "A20230033929", "40 a", 3⟩, ⟨"§ 40", "A20230033929", "62", 0⟩, ⟨"§ 40", "A20230033929", "1", 1⟩, ⟨"§ 40", "A20230033929", "1", 2⟩, ⟨"§ 43", "A20230033929", "44", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"§ 40", "A20230033929 § 1, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_B20120135805_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "B20120135805", "34", 0⟩]
def expectedExtFaults_B20120135805_0 : List ParaFault := []
theorem ext_verified_B20120135805_0 : checkExtParaRefsTo DkLaw.D.B20120135805.law extRefs_B20120135805_0 = expectedExtFaults_B20120135805_0 := by decide +kernel

end DkLaw.C.B20070009305
