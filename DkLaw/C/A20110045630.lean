import DkLaw.Basic
import DkLaw.D.A20240142029
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229
import DkLaw.D.A20260063929

namespace DkLaw.C.A20110045630
open DkLaw

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 205, stk. 1", "A20240142029", "20", 0⟩, ⟨"§ 205, stk. 1", "A20240142029", "22", 2⟩, ⟨"§ 205, stk. 1", "A20240142029", "23", 1⟩, ⟨"§ 205, stk. 1", "A20240142029", "27", 1⟩, ⟨"§ 205, stk. 1", "A20240142029", "28", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := [⟨"§ 205, stk. 1", "A20240142029 § 22, stk. 2", "stk_out_of_range"⟩, ⟨"§ 205, stk. 1", "A20240142029 § 23", "repealed_para"⟩]
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 196, stk. 1", "A20250020629", "31", 8⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20250033129", "371", 0⟩, ⟨"§ 79, stk. 7", "A20250033129", "144", 0⟩, ⟨"§ 79, stk. 7", "A20250033129", "149", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 210, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 210, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 152, stk. 3", "A20260040229", "150", 0⟩, ⟨"§ 152, stk. 3", "A20260040229", "152", 0⟩, ⟨"§ 152, stk. 3", "A20260040229", "163", 1⟩, ⟨"§ 152, stk. 3", "A20260040229", "163", 2⟩, ⟨"§ 224, stk. 3", "A20260040229", "150", 0⟩, ⟨"§ 224, stk. 3", "A20260040229", "152", 0⟩, ⟨"§ 224, stk. 3", "A20260040229", "163", 1⟩, ⟨"§ 224, stk. 3", "A20260040229", "163", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260043229", "10", 0⟩, ⟨"§ 3, stk. 1", "A20260043229", "5 a", 0⟩, ⟨"§ 3, stk. 1", "A20260043229", "5 b", 0⟩, ⟨"§ 15, stk. 1", "A20260043229", "106", 0⟩, ⟨"§ 16", "A20260043229", "106", 2⟩, ⟨"§ 16", "A20260043229", "106", 0⟩, ⟨"§ 100, stk. 2", "A20260043229", "233", 0⟩, ⟨"§ 100, stk. 2", "A20260043229", "234", 1⟩, ⟨"§ 100, stk. 2", "A20260043229", "234", 2⟩, ⟨"§ 100, stk. 2", "A20260043229", "234", 3⟩, ⟨"§ 100, stk. 2", "A20260043229", "235", 0⟩, ⟨"§ 177, stk. 4", "A20260043229", "106", 0⟩, ⟨"§ 177, stk. 4", "A20260043229", "107", 0⟩, ⟨"§ 197", "A20260043229", "345", 0⟩, ⟨"§ 211, stk. 1", "A20260043229", "196", 1⟩, ⟨"§ 211, stk. 1", "A20260043229", "197", 0⟩, ⟨"§ 211, stk. 1", "A20260043229", "345", 2⟩, ⟨"§ 215", "A20260043229", "356", 0⟩, ⟨"§ 224, stk. 1", "A20260043229", "10", 2⟩, ⟨"§ 224, stk. 1", "A20260043229", "9", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 224, stk. 1", "A20260043229 § 9", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 160, stk. 4", "A20260063929", "20", 0⟩, ⟨"§ 160, stk. 4", "A20260063929", "20 a", 0⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.A20110045630
